module ch #(parameter P = 5) (output logic [3:0] o);
  typedef enum logic [3:0] { C = P + 1, D } e_t;
  assign o = D;
endmodule
module dut (output logic [3:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    ch #(.P(i)) u (.o(o[i]));
  end
endmodule
