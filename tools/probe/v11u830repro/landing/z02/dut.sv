package lite_pkg;
  typedef struct packed {
    int unsigned DLY;
    bit          HLD;
  } hsk_t;
  typedef struct packed {
    int unsigned ADR;
    int unsigned DAT;
  } bus_t;
  localparam hsk_t HSK_DEF = '{DLY: 1, HLD: 1'b0};
  localparam bus_t BUS_DEF = '{ADR: 8, DAT: 16};
endpackage
interface lite_if #(
  parameter lite_pkg::hsk_t HSK = lite_pkg::HSK_DEF,
  parameter lite_pkg::bus_t BUS = lite_pkg::BUS_DEF,
  parameter logic [7:0]     NUL = 'x
) (
  input logic clk,
  input logic rst
);
  logic                 vld;
  logic [BUS.ADR-1:0]   adr;
  logic [BUS.DAT-1:0]   dat;
  logic                 trn;
  logic                 trn_dly [0:HSK.DLY];
  assign trn = vld;
  assign trn_dly[0] = trn;
  for (genvar i = 1; i <= HSK.DLY; i++) begin : gen_dly
    always_ff @(posedge clk) trn_dly[i] <= trn_dly[i-1];
  end
  modport man (output vld, adr, dat, input  trn, trn_dly);
  modport sub (input  vld, adr, dat, trn, trn_dly);
endinterface
module mux #(
  parameter int unsigned IFN = 2,
  localparam int unsigned IFL = $clog2(IFN)
) (
  input logic [IFL-1:0] sel,
  lite_if.sub sub [IFN-1:0],
  lite_if.man man
);
  logic [IFN-1:0] vld;
  for (genvar i = 0; i < IFN; i++) begin : gen_req
    assign vld[i] = sub[i   ].vld;
  end
  assign man.vld = vld[sel];
  assign man.adr = sub[ 0 ].adr;
  assign man.dat = sub[0              ].trn_dly[sub[0].HSK.DLY] ? sub[0].dat : 'x;
endmodule
module top (
  input logic clk,
  input logic rst
);
  localparam lite_pkg::hsk_t HSK = '{DLY: 2, HLD: 1'b1};
  lite_if #(.HSK(HSK), .NUL('x)) a [1:0] (.clk, .rst);
  lite_if #(.HSK(HSK)) m (.clk, .rst);
  logic [0:0] sel;
  mux #(.IFN(2)) u_mux (.sel, .sub(a), .man(m));
endmodule
