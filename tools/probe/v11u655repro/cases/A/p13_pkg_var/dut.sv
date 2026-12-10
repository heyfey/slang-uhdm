package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
package pk2;
  logic [7:pk::CFG.lo] pv;
endpackage
module dut (output logic o);
  assign o = pk2::pv[7];
endmodule
