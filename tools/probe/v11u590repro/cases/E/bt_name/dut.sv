module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef logic [1:0] B;
    typedef enum B {X, Y} T;
    T w;
    assign o = i;
  end
endmodule
