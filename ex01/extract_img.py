import re, base64, os

with open('exam.md', 'r') as f:
    content = f.read()

os.makedirs('img', exist_ok=True)
matches = re.findall(r'!\[.*?\]\(data:image/(png|jpeg|jpg);base64,(.*?)\)', content)

for i, (ext, b64) in enumerate(matches, 1):
    img_data = base64.b64decode(b64)
    with open(f'img/exam_img_{i}.{ext}', 'wb') as img_file:
        img_file.write(img_data)

print(f'Extracted {len(matches)} images.')
