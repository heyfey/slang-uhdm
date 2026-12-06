module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef union packed {logic [3:0] a; logic [3:0] b;} T;
    T w;
    assign o = i;
  end
endmodule
