#!/bin/bash

html_file="index.html"

cat << EOF > "$html_file" 
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>PDF Links</title>
  <style>
    .title {
      font-size: 1.2em;
      font-weight: bold;
    }
  </style>
</head>
<body>
  <input type="text" id="keywords" placeholder="Search...">
  <ol id="paper_list">
EOF

for file in $(find papers/ -type f -name "*.pdf"); do
  title=$(pdfinfo "${file}" | sed -n "s/^Title: \+\(.*\)$/\1/p")
  authors=$(pdfinfo "${file}" | sed -n "s/^Author: \+\(.*\)$/\1/p")
  echo "    <li><a target=\"_blank\" href=\"$file\"><span class=\"title\">$title</span><br>$authors</a></li>" >> "$html_file"
done

cat << EOF >> "$html_file"
  </ol>
</body>
<script>
  const searchInput = document.getElementById('keywords');
  const listItems = Array.from(document.getElementById('paper_list').getElementsByTagName('li'));

  searchInput.addEventListener('input', (e) => {
    const lower_keywords = e.target.value.toLowerCase();
    const filters = lower_keywords.split(' ').filter(k => k.trim() !== '');

    listItems.forEach((item) => {
      const text = item.textContent.toLowerCase();
      const matches = filters.every(filter => text.includes(filter));
      if (matches) {
        item.style.display = '';
      } else {
        item.style.display = 'none';
      }
    });
  });
</script>
</html>
EOF
