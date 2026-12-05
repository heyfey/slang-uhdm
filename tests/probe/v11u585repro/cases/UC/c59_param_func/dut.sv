module top(output wire [31:0] o);
function automatic logic [3:0] f(input int v); return v[3:0]; endfunction localparam logic [3:0] Q = f(6);
assign o = $unsigned({Q, 4'h3});
endmodule
