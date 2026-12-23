package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [7:0] UD = 'd5;
  parameter logic signed [3:0] SSD = 4'sd5;
  parameter logic [3:0] SO = 4'o11;
  parameter int UO = 'o17;
endpackage
module top #(parameter int N = 2) (input logic clk, input logic [31:0] a, output logic [31:0] q [N][5]);
  function automatic logic [31:0] f0();
    return pk::SD;
  endfunction
  function automatic logic [31:0] f1();
    return pk::UD;
  endfunction
  function automatic logic [31:0] f2();
    return pk::SSD;
  endfunction
  function automatic logic [31:0] f3();
    return pk::SO;
  endfunction
  function automatic logic [31:0] f4();
    return pk::UO;
  endfunction
  assign q[0][0] = f0();
  assign q[0][1] = f1();
  assign q[0][2] = f2();
  assign q[0][3] = f3();
  assign q[0][4] = f4();
endmodule
