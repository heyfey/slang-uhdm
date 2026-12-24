module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  typedef enum logic [2:0] {E0, E1, E2} e_t;
  localparam logic [3:0] Q = 4'b0110;
  localparam int K = 2;
  function automatic logic [1:0] f(input logic [1:0] a); return a; endfunction
  assign y = {1'b1 << 2, 1'b1 ? 2'b01 : 2'b10};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
