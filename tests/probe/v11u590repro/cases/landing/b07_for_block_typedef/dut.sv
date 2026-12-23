module dut (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    typedef struct packed {logic [3:0] a;} T;
    T w;
  end
  assign o = i;
endmodule
