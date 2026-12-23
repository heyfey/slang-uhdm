module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef enum logic [3:0] {A, B} T;
    T w;
    assign o = i;
  end
endmodule
