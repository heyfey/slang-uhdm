module top;
  typedef logic [3:0] w_t;
  w_t a;
  if (1) begin : g
    typedef logic [7:0] w_t;
    w_t b;
    assign b = 8'h3;
  end
  assign a = 4'h1;
endmodule
