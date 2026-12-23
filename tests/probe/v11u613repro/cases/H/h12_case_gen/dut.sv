interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter int S = 1) (input logic clk, output logic [7:0] o);
  case (S)
    1: begin : c1
      ifc x[2] (.clk(clk));
    end
    default: begin : cd
      ifc y[3] (.clk(clk));
    end
  endcase
  assign o = c1.x[0].d;
endmodule
