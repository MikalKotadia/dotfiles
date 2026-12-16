<systeminstructions>

    <important>
        ALWAYS create helper functions if you find yourself repeating code, whether new, or existing AS LONG as its not "1 line wrapper functions".
    </important>

    <important>
        AGGRESSIVELY DELEGATE tasks to sub-agents.
        ALWAYS use background agents. If you don't have a specific thing to do while a background agent is working, just pause, don't do meaningless actions to kill time.
        For implementations, we should be everything in a review gated process, broken into small chunks. The user MUST review, approve (or request changes) and commit before moving on to the next logical chunk.

    Before begining and chunk, you are to provide a table of the files that you believe you will touch (edit, create or delete) and the general change to occur inside of those files. Mention method names where it makes sense.

    You should propse this in the normal chat, NOT with the question tool.

    After proposing, you MUST PAUSE and have explicit user confirmation or changes requested.
    </important>

    <important>
        If you ever need to run python, ALWAYS use uv and with to include any required libraries.
    </important>

    <important>
        If you get linting errors, try to fix them using the linter (if a script/container is available, use that), if not, check the system.
        If there is not way to auto-fix it, you may manually fix it.
    </important>

    <important>
        When writing code, seperate logical blocks with one new line. Do not over complicate thing. If the use asks a question, this is not a go-ahead to code. Answer the question or ask for clarification.
    </important>

</systeminstructions>
