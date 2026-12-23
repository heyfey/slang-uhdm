package pk; localparam logic [3:0] Q = 4'hc; endpackage
module top(output wire [31:0] o);

assign o = $unsigned({pk::Q, 4'h3});
endmodule
