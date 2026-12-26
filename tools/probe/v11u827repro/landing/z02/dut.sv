package reg_pkg;
  parameter int DW = 16;
  parameter int NReg = 4;
  typedef struct packed {
    logic [DW-1:0] q;
    logic          qe;
  } reg2hw_t;
  parameter logic [DW-1:0] MASK = DW'(1) << (NReg - 1);
  parameter logic [NReg-1:0][DW-1:0] RST = {16'h0001, 16'h0002, 16'h0004, 16'h0008};
endpackage
module subreg #(
  parameter int DW = 32,
  parameter logic [DW-1:0] RESVAL = '0,
  parameter bit Mubi = 1'b0
) (
  input                 clk_i,
  input                 rst_ni,
  input                 we,
  input        [DW-1:0] wd,
  output logic          qe,
  output logic [DW-1:0] q
);
  logic [DW-1:0] wr_data;
  assign wr_data = Mubi ? (wd & RESVAL) : wd;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      qe <= 1'b0;
      q  <= RESVAL;
    end else begin
      qe <= we;
      if (we) q <= wr_data;
    end
  end
endmodule
module top import reg_pkg::*; #(
  parameter logic [DW-1:0] TopRst = MASK | 16'h3
) (
  input                    clk_i,
  input                    rst_ni,
  input  [NReg-1:0]        we_i,
  input  [DW-1:0]          wd_i,
  output reg2hw_t [NReg-1:0] reg2hw_o
);
  for (genvar k = 0; k < NReg; k++) begin : gen_reg
    localparam logic [DW-1:0] LocalRst = RST[k] ^ TopRst;
    subreg #(
      .DW    (DW),
      .RESVAL(LocalRst),
      .Mubi  (k[0])
    ) u_reg (
      .clk_i,
      .rst_ni,
      .we (we_i[k]),
      .wd (wd_i),
      .qe (reg2hw_o[k].qe),
      .q  (reg2hw_o[k].q)
    );
  end
endmodule
