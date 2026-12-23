module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef enum logic [$clog2(4)-1:0] {X, Y} T;
    T w;
    assign o = i;
  end
endmodule
