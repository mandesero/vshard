local function prepare(args, position)
    if args == nil then
        args = {}
    end
    if type(args) ~= 'table' then
        error('remaining_timeout_arg requires an argument array', 2)
    end
    if type(position) ~= 'number' or position < 1 or
       position % 1 ~= 0 or position > #args + 1 then
        error('remaining_timeout_arg must be a valid argument position', 2)
    end
    local result = {}
    for key, value in pairs(args) do
        result[key] = value
    end
    return result
end

return {prepare = prepare}
