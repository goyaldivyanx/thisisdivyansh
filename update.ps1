$content = Get-Content -Path "d:\Portfolio2\index.html" -Raw -Encoding UTF8

# 1. Delete duped chunk
$content = $content -replace '(?s)<!-- 5\. EXPERIENCE & ACHIEVEMENTS -->.*?<!-- 6\. WHAT I''M LOCKED IN ON -->', '<!-- 6. WHAT I''M LOCKED IN ON -->'

# 2. Modify Heading
$content = $content.Replace('<h2 class="section-title">Product + Execution</h2>', '<h2 class="section-title">Stuff I am working on</h2>')

# 3. Form injection
$replacement = @"
                    <div style="text-align: center; margin-bottom: 2.5rem;">
                        <span style="font-size: 2rem; font-family: 'Montserrat', sans-serif; font-weight: 900; background: var(--accent-yellow); padding: 0.5rem 2rem; border: 2px solid #111; border-radius: 8px; box-shadow: 2px 2px 0px #111;">I’m in.</span>
                    </div>

                    <form action="#" method="POST" style="display: flex; flex-direction: column; gap: 1.5rem; margin-bottom: 2.5rem; background: #fff; padding: 2.5rem; border: 2px solid #111; border-radius: 8px; box-shadow: 4px 4px 0px #111;">
                        <div style="text-align: left;">
                            <label for="name" style="display: block; font-family: 'Montserrat', sans-serif; font-weight: 800; color: #111; margin-bottom: 0.5rem; text-transform: uppercase; font-size: 0.9rem;">Name</label>
                            <input type="text" id="name" name="name" placeholder="Your Name" required style="width: 100%; padding: 1rem; font-family: 'Inter', sans-serif; font-size: 1rem; border: 2px solid #111; border-radius: 6px; box-shadow: inset 3px 3px 0px rgba(0,0,0,0.05); outline: none;">
                        </div>
                        <div style="text-align: left;">
                            <label for="email" style="display: block; font-family: 'Montserrat', sans-serif; font-weight: 800; color: #111; margin-bottom: 0.5rem; text-transform: uppercase; font-size: 0.9rem;">Email</label>
                            <input type="email" id="email" name="email" placeholder="your@email.com" required style="width: 100%; padding: 1rem; font-family: 'Inter', sans-serif; font-size: 1rem; border: 2px solid #111; border-radius: 6px; box-shadow: inset 3px 3px 0px rgba(0,0,0,0.05); outline: none;">
                        </div>
                        <div style="text-align: left;">
                            <label for="message" style="display: block; font-family: 'Montserrat', sans-serif; font-weight: 800; color: #111; margin-bottom: 0.5rem; text-transform: uppercase; font-size: 0.9rem;">Message</label>
                            <textarea id="message" name="message" rows="4" placeholder="What are we building?" required style="width: 100%; padding: 1rem; font-family: 'Inter', sans-serif; font-size: 1rem; border: 2px solid #111; border-radius: 6px; box-shadow: inset 3px 3px 0px rgba(0,0,0,0.05); outline: none; resize: vertical;"></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary magnetic" style="padding: 1.25rem 2rem; font-size: 1.1rem; width: 100%; margin-top: 1rem; font-family: 'Montserrat', sans-serif; font-weight: 800; text-transform: uppercase; border: 2px solid #111; border-radius: 6px; background: #111; color: #fff; cursor: pointer; transition: all 0.2s ease;">Send Message ↗</button>
                    </form>

                    <div class="contact-methods" style="display: flex; gap: 1rem; flex-wrap: wrap; justify-content: center;">
"@

$content = $content -replace '(?s)<div style="text-align: center; margin-bottom: 2\.5rem;">.*?<div class="contact-methods" style="display: flex; gap: 1rem; flex-wrap: wrap; justify-content: center;">', $replacement
[IO.File]::WriteAllText("d:\Portfolio2\index.html", $content, [System.Text.Encoding]::UTF8)

Write-Host "SUCCESS"
