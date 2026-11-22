module dut #(w_p, v_p = 2) (input clk, output logic [w_p-1:0] o);
  always_ff @(posedge clk) o <= o + w_p'(v_p);
endmodule
module top; endmodule
