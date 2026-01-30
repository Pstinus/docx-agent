-- Folder Action: Convert DOC to DOCX
-- Automatically converts .doc files to .docx when added to the folder
-- Requires Microsoft Word to be installed

on adding folder items to thisFolder after receiving theseItems
    repeat with anItem in theseItems
        set itemPath to POSIX path of anItem

        -- Only process .doc files (not .docx)
        if itemPath ends with ".doc" then
            -- Calculate output path
            set outputPath to (text 1 thru -5 of itemPath) & ".docx"

            -- Skip if .docx already exists
            tell application "System Events"
                if exists file outputPath then
                    return
                end if
            end tell

            -- Convert using Microsoft Word
            try
                tell application "Microsoft Word"
                    activate
                    open anItem
                    set theDoc to active document
                    save as theDoc file name outputPath file format format document
                    close theDoc saving no
                end tell

                -- Delete the original .doc file
                tell application "System Events"
                    delete file itemPath
                end tell

                -- Show notification
                display notification "Converted and removed: " & (name of anItem as text) with title "DOC to DOCX"

            on error errMsg
                display notification "Failed: " & errMsg with title "DOC to DOCX Error"
            end try
        end if
    end repeat
end adding folder items to
