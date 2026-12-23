parameter logic [3:0] K = 4'd6;
module b(input logic [7:0] x); endmodule
module top; b u(.x(K + 1)); endmodule
