module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef union packed {logic [3:0] a; logic [3:0] b;} T;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
