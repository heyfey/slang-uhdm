module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  case (1)
    1: begin : g
      assign o[0][E:W] = m[0][2:1];
      assign o[1][E:W] = m[1][2:1];
    end
  endcase
endmodule
