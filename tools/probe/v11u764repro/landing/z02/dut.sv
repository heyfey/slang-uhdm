package pk;
  parameter logic [1:0] MXL = 2'd1;
  parameter int DEC = 12;
  parameter int OCT = 'o17;
  parameter logic [7:0] HEXV = 8'hA5;
  typedef struct packed { logic en; logic [3:0] cfg; } ram_cfg_t;
endpackage
module top #(parameter int N = 2, parameter bit RAMS = 0) (
  input  logic clk,
  input  pk::ram_cfg_t cfg_i,
  output pk::ram_cfg_t [N-1:0] cfg_o,
  output logic [1:0] ixl [N],
  output int d [N],
  output logic [7:0] h
);
  for (genvar i = 0; i < N; i++) begin : g_stage
    always_ff @(posedge clk) begin
      ixl[i] <= pk::MXL;
      d[i] <= pk::DEC + pk::OCT;
    end
  end
  if (!RAMS) begin : gen_norams
    assign cfg_o = '0;
    assign h = pk::HEXV;
  end else begin : gen_rams
    assign cfg_o = {N{cfg_i}};
    assign h = 8'h0;
  end
endmodule
