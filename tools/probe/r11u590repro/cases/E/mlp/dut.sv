module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  localparam int W = 4;
  if (P) begin : g
    typedef enum logic [W-1:0] {A, B} T;
    T w;
    assign o = i;
  end
endmodule
