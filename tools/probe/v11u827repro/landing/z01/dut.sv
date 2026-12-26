package cfg_pkg;
  parameter int unsigned NumAlerts = 3;
  parameter int unsigned AW = 8;
  typedef enum logic [AW-1:0] {
    StIdle = 8'h01,
    StRun  = 8'h02,
    StDone = 8'h04
  } st_e;
  parameter logic [AW-1:0] RESVAL = {AW{1'b1}} - 1;
  parameter int unsigned Tot = NumAlerts + 2;
endpackage
package spare_pkg;
  parameter int Z = 4;
  typedef logic [Z-1:0] z_t;
  parameter z_t ZV = Z + 1;
endpackage
module sub #(
  parameter int W = 4,
  parameter logic [W-1:0] ResetValue = '0
) (
  input  logic         clk_i,
  input  logic         rst_ni,
  input  logic [W-1:0] d_i,
  output logic [W-1:0] q_o
);
  always_ff @(posedge clk_i or negedge rst_ni)
    if (!rst_ni) q_o <= ResetValue;
    else q_o <= d_i;
endmodule
module top import cfg_pkg::*; (
  input  logic                 clk_i,
  input  logic                 rst_ni,
  input  logic [AW-1:0]        d_i,
  output logic [AW-1:0]        q_o,
  output logic [NumAlerts-1:0] alert_o
);
  logic [Tot-1:0] t;
  for (genvar i = 0; i < NumAlerts; i++) begin : gen_alert
    logic [AW-1:0] loc;
    st_e gst;
    assign gst = st_e'(d_i);
    assign loc = (gst == StRun) ? d_i : RESVAL;
    assign alert_o[i] = loc[i];
  end
  assign t = {Tot{d_i[0]}};
  sub #(.W(AW), .ResetValue(RESVAL)) u_sub (.clk_i, .rst_ni, .d_i, .q_o);
endmodule
