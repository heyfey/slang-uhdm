module ch #(parameter P = 3) (output logic [3:0] o);
  localparam S = 2;
  typedef enum logic [3:0] { C = S * 2, D } e_t;
  assign o = C;
endmodule
module dut (output logic [3:0] o1, o2);
  if (1) begin : g
    ch u (.o(o1));
  end
  ch u2 (.o(o2));
endmodule
