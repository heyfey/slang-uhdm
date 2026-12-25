interface bus_if #(
  parameter int DLY = 1,
  parameter logic [7:0] RST = 'x
) (
  input logic clk
);
  logic       vld;
  logic [7:0] dat;
  logic       req_dly [0:DLY];
  modport man (output vld, dat, input  req_dly);
  modport sub (input  vld, dat, output req_dly);
endinterface
module dev #(
  parameter int N = 2,
  parameter logic [7:0] INIT = 'x
) (
  bus_if.sub sub,
  output logic [N-1:0] o
);
  logic [$bits(INIT)-1:0] r;
  assign r = INIT;
  assign sub.req_dly[0      ] = sub.vld;
  assign sub.req_dly[ 1 ] = sub.dat[0];
  for (genvar g = 0; g < N; g++) begin : gen_o
    assign o[g] = sub.dat[g] ^ sub.req_dly[ 0 ] ^ r[g];
  end
endmodule
module top (
  input  logic       clk,
  output logic [1:0] o
);
  bus_if #(.DLY(1), .RST('x)) b (clk);
  assign b.vld = 1'b1;
  assign b.dat = 8'h5a;
  dev #(.N(2), .INIT(8'bxxxx_xxxx)) u (.sub(b), .o);
endmodule
