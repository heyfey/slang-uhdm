module top (output struct packed {logic [1:0] a; logic [1:0] b;} o);
  localparam logic [7:0] T [2] = '{8'h0, 8'hA5};
  assign o = T[1];
endmodule
