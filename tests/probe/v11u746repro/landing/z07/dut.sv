package cfg_pkg;
  parameter int BASE_AW = 6;
endpackage
interface reg_if #(parameter int AW = cfg_pkg::BASE_AW, parameter int DW = 16);
  localparam int SW = DW / 8;
  logic [AW-1:0] address;
  logic [DW-1:0] wdata;
  logic [SW-1:0] strobe;
  modport master (output address, output wdata, output strobe);
  modport slave (input address, input wdata, input strobe);
endinterface
module ext (input logic [5:0] i_address, input logic [1:0] i_strobe, output logic o);
  assign o = ^{i_address, i_strobe};
endmodule
module blk (reg_if.slave r, output logic o);
  ext u_ext (.i_address(r.address[5:0]), .i_strobe(r.strobe[1:0]), .o(o));
endmodule
module drv (reg_if.master r);
  assign r.address = '0;
  assign r.wdata = '0;
  assign r.strobe = '0;
endmodule
module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    reg_if #(.AW(6 + i), .DW(16 * (i + 1))) r ();
    drv u_drv (.r(r));
    blk u_blk (.r(r), .o(o[i]));
  end
endmodule
