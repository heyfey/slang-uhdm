package a_pkg;
  typedef struct packed {
    integer unsigned paddr_width;
    integer unsigned vaddr_width;
    integer unsigned banks;
    integer unsigned feat;
  } cfg_s;
  localparam cfg_s base_cfg_p = '{
    paddr_width : 40,
    vaddr_width : 39,
    banks       : 2,
    feat        : 3
  };
  localparam cfg_s big_override_p = '{
    paddr_width : 56,
    default     : "inv"
  };
  localparam cfg_s big_cfg_p = '{
    paddr_width : (big_override_p.paddr_width == "inv") ? base_cfg_p.paddr_width : big_override_p.paddr_width,
    vaddr_width : (big_override_p.vaddr_width == "inv") ? base_cfg_p.vaddr_width : big_override_p.vaddr_width,
    banks       : (big_override_p.banks == "inv") ? base_cfg_p.banks : big_override_p.banks,
    feat        : (big_override_p.feat == "inv") ? base_cfg_p.feat : big_override_p.feat
  };
  typedef enum bit [1:0] { e_base = 0, e_big = 1 } cfg_e;
  localparam cfg_s [1:0] all_cfgs_gp = { big_cfg_p, base_cfg_p };
endpackage
package b_pkg;
  import a_pkg::*;
  localparam int unsigned dflt_banks_lp = base_cfg_p.banks;
endpackage
module pipe import a_pkg::*; import b_pkg::*; #(
  parameter cfg_e params_p = e_base,
  localparam cfg_s proc_param_lp = all_cfgs_gp[params_p],
  localparam int unsigned paddr_width_p = proc_param_lp.paddr_width,
  localparam int unsigned vaddr_width_p = proc_param_lp.vaddr_width,
  localparam int unsigned banks_p = proc_param_lp.feat[0] ? proc_param_lp.banks : 1
) (
  input  logic [paddr_width_p-1:0] pa_i,
  output logic [vaddr_width_p-1:0] va_o,
  output logic [banks_p-1:0]       b_o
);
  typedef struct packed { logic [vaddr_width_p-1:0] pc; logic v; } res_s;
  res_s reservation;
  assign reservation = '{pc : pa_i[0+:vaddr_width_p], v : 1'b1};
  assign va_o = reservation.pc[0+:vaddr_width_p];
  assign b_o  = '0;
endmodule
module top (input logic [55:0] pa_i, output logic [38:0] va0, output logic [38:0] va1, output logic [1:0] b0, output logic [1:0] b1);
  pipe #(.params_p(a_pkg::e_base)) u0 (.pa_i(pa_i[39:0]), .va_o(va0), .b_o(b0));
  pipe #(.params_p(a_pkg::e_big))  u1 (.pa_i(pa_i), .va_o(va1), .b_o(b1));
endmodule
