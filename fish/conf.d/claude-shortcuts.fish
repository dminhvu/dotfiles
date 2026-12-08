# Folder shortcuts: cd into the folder, then open Claude there.
# Extra words go to claude: `hq -c` = continue the last HQ session, `wsj --resume` = pick one.
# Machine-only shortcuts go in conf.d/claude-shortcuts-local.fish (not in the repo).

function _cd_claude --argument-names dir
    cd $dir; or return
    claude $argv[2..-1]
end

function hq --description 'cd ~/hq + claude'
    _cd_claude ~/hq $argv
end

function wsj --description 'cd ~/dminhvu/workingstudentjobs.de + claude'
    _cd_claude ~/dminhvu/workingstudentjobs.de $argv
end

function study --description 'cd ~/study + claude'
    _cd_claude ~/study $argv
end

# study-<module> for every module folder in ~/study (study-cclab, study-dds, study-vmrs, ...).
# A new module folder gets its shortcut in the next new terminal.
for d in ~/study/*/
    set -l m (basename $d)
    contains -- $m progress-log projects; and continue
    function study-$m --inherit-variable d --description "cd $d + claude"
        _cd_claude $d $argv
    end
end
