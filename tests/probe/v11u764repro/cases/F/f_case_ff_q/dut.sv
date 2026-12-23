package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter int PI = 12;
  parameter int NI = -3;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
  parameter logic [7:0] HX = 8'hA5;
  parameter logic [1:0] BN = 2'b10;
endpackage
module top #(parameter int N = 2) (input logic clk, output logic [31:0] q [N][9]);
  case (N)
    2: begin : g
      always_ff @(posedge clk) begin
        q[0][0] <= pk::SD;
        q[0][1] <= pk::UD;
        q[0][2] <= pk::PI;
        q[0][3] <= pk::NI;
        q[0][4] <= pk::SSD;
        q[0][5] <= pk::SO;
        q[0][6] <= pk::UO;
        q[0][7] <= pk::HX;
        q[0][8] <= pk::BN;
      end
    end
    default: begin : h
    end
  endcase
endmodule
