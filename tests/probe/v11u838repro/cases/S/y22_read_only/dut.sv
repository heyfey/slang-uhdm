module top(output logic o);
  struct {
    logic x;
    logic z;
  } k [1:0];
  assign o = k[1].z;
endmodule
