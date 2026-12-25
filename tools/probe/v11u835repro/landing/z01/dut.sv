// parameters of the compilation unit, of a package and of the module, of
// several types and literal forms, read whole and inside expressions, into
// targets of other widths, in a localparam, a continuous assignment, a
// process and a port connection
parameter int U_INT = 12;
parameter logic [7:0] U_VEC = 8'hA5;
parameter bit signed [3:0] U_SGN = -4'sd3;
parameter byte U_BYTE = 8'd200;
parameter integer U_INTG = 'h1F;
parameter logic U_BIT = 1'b1;
localparam logic [11:0] U_LOC = 12'o777;
package pk;
  parameter int P_INT = 12;
  parameter logic [7:0] P_VEC = 8'hA5;
endpackage
module sink(input logic [15:0] d, output logic [15:0] q);
  assign q = d;
endmodule
module top #(parameter int M_INT = 12, parameter logic [7:0] M_VEC = 8'hA5)
           (output logic [3:0] narrow, output logic [31:0] wide, output logic [7:0] same,
            output logic signed [7:0] sg, output logic [15:0] conn, output logic one);
  localparam int L_WHOLE = U_INT;
  localparam logic [7:0] L_VEC = U_VEC;
  localparam int L_EXPR = U_INT + 1;
  localparam logic [15:0] L_CAT = {U_VEC, U_BYTE};
  localparam int L_PKG = pk::P_INT;
  localparam int L_MOD = M_INT;
  logic [15:0] t;
  assign narrow = U_VEC;
  assign wide = U_VEC;
  assign same = U_VEC;
  assign sg = U_SGN;
  assign one = U_BIT;
  always_comb begin
    t = U_INT;
    t = U_INTG;
    t = U_LOC;
    t = pk::P_VEC;
    t = M_VEC;
    t = L_WHOLE + L_VEC + L_EXPR + L_CAT[3:0] + L_PKG + L_MOD;
  end
  sink u(.d(U_BYTE), .q(conn));
endmodule
