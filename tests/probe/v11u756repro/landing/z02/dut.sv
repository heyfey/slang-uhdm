package h_pkg;
  localparam logic [15:0] mask_a_lp = 16'h0_0???;
  localparam logic [31:0] mask_b_lp = 32'h00??_1?0?;
endpackage
module dec import h_pkg::*; (input logic [15:0] i, input logic [31:0] w, output logic y, output logic z, output logic q);
  localparam int width_lp = 16;
  always_comb begin
    y = 1'b0;
    casez (i)
      width_lp'('h0_0???) : y = 1'b1;
      width_lp'('h1_0??0) : y = 1'b0;
      16'h0_1???          : y = 1'b1;
      default             : y = 1'b0;
    endcase
  end
  assign z = (w ==? mask_b_lp);
  assign q = (i ==? mask_a_lp);
endmodule
module top (input logic [15:0] i, input logic [31:0] w, output logic y, output logic z, output logic q);
  dec u (.i, .w, .y, .z, .q);
endmodule
