"""Update the resource slide after real deployment. Uses Python standard library only."""
import argparse, json, pathlib, tempfile, zipfile, os
import xml.etree.ElementTree as ET
from urllib.parse import urlparse
p=argparse.ArgumentParser();p.add_argument('--repo',required=True);p.add_argument('--app',required=True)
a=p.parse_args()
for u in (a.repo,a.app):
    parsed=urlparse(u)
    if parsed.scheme!='https' or not parsed.netloc: p.error('Use valid HTTPS URLs')
root=pathlib.Path(__file__).resolve().parent
deck=root/'presentation/ACLR_Capstone_Course.pptx'
ns={'a':'http://schemas.openxmlformats.org/drawingml/2006/main','p':'http://schemas.openxmlformats.org/presentationml/2006/main','r':'http://schemas.openxmlformats.org/officeDocument/2006/relationships'}
rels_ns='http://schemas.openxmlformats.org/package/2006/relationships'
with zipfile.ZipFile(deck) as z: payload={n:z.read(n) for n in z.namelist()}
changed=0
for name in list(payload):
    if not name.startswith('ppt/slides/slide') or not name.endswith('.xml'): continue
    doc=ET.fromstring(payload[name]);updated=False
    relpath=name.replace('ppt/slides/','ppt/slides/_rels/')+'.rels'
    rels=ET.fromstring(payload[relpath]) if relpath in payload else ET.Element('{'+rels_ns+'}Relationships')
    for shape in doc.findall('.//p:sp',ns):
        parts=shape.findall('.//a:t',ns); full=''.join(x.text or '' for x in parts)
        url=None
        if full.startswith('GitHub repository: '): url=a.repo;label='GitHub repository: '
        elif full.startswith('Shiny application: '): url=a.app;label='Shiny application: '
        if not url: continue
        if len(url)>180: p.error('Use a canonical project URL shorter than 180 characters')
        parts[0].text=label+url
        for t in parts[1:]:t.text=''
        run=shape.find('.//a:r',ns)
        if run is None:raise RuntimeError('Text run not found')
        props=run.find('a:rPr',ns)
        if props is None:props=ET.Element('{'+ns['a']+'}rPr');run.insert(0,props)
        props.set('sz','1800')
        for old in props.findall('a:hlinkClick',ns):props.remove(old)
        rid='rIdCapstoneRepo' if label.startswith('GitHub') else 'rIdCapstoneApp'
        ET.SubElement(props,'{'+ns['a']+'}hlinkClick',{'{'+ns['r']+'}id':rid})
        for old in list(rels):
            if old.attrib.get('Id')==rid:rels.remove(old)
        ET.SubElement(rels,'{'+rels_ns+'}Relationship',{'Id':rid,'Type':ns['r']+'/hyperlink','Target':url,'TargetMode':'External'})
        changed+=1;updated=True
    if updated:
        payload[name]=ET.tostring(doc,encoding='utf-8',xml_declaration=True)
        payload[relpath]=ET.tostring(rels,encoding='utf-8',xml_declaration=True)
if changed!=2:raise RuntimeError(f'Expected 2 resource links, found {changed}; file unchanged')
temp=deck.with_suffix('.tmp.pptx')
with zipfile.ZipFile(temp,'w',zipfile.ZIP_DEFLATED) as z:
    for n,b in payload.items():z.writestr(n,b)
with zipfile.ZipFile(temp) as z: assert z.testzip() is None
os.replace(temp,deck)
(root/'presentation/links.json').write_text(json.dumps({'github_repository':a.repo,'shiny_application':a.app,'status':'URLs supplied; verify browser access'},ensure_ascii=False,indent=2),encoding='utf-8')
print('Updated the PPT and links.json. Check links and layout before uploading.')
