package pk;
  localparam int P = 'b0;
endpackage
module top;
  import pk::P;
  logic [P:0] v;
endmodule
