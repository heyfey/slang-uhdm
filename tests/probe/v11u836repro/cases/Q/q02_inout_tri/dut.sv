module top(z, e);
  (* pull = "up" *)
  inout z;
  tri z;
  input e;
  assign z = e ? 1'b0 : 1'bz;
endmodule
