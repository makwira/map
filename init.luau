--!strict

return function<Input, Output>(TargetTable: {Input}, Former: (Item: Input, Index: number) -> Output): {Output}
    local Result: {Output} = {}

    for Index: number, Item: Input in ipairs(TargetTable) do
        Result[Index] = Former(Item, Index)
    end

    return Result
end
