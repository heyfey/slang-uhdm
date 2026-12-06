module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed {logic [3:0] a;} T;
  for (genvar k = 0; k < 1; k++) begin : g
    if (P) begin : h
      T w;
      assign o = i;
    end
  end
endmodule
