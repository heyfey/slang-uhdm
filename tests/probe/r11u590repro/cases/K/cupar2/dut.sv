class T #(int N = 1); int a; endclass
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T #(2) w;
    assign o = i;
  end
endmodule
