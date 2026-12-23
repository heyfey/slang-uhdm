localparam A = 16;
localparam [A:0] MAP = 5;
module m1 #(parameter D = MAP) ();
endmodule
module top();
  m1 a();
  m1 #(.D(MAP)) b();
endmodule
