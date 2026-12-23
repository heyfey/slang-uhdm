module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  localparam int W = 2;
  if (P) begin : g
    typedef enum logic [W-1:0] {X, Y} T;
    T w;
    assign o = i;
  end
endmodule
