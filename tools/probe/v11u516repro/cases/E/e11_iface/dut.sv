interface ifc;
  localparam logic [3:0][7:0] T = {8'h1, 8'h2, 8'h3, 8'h4};
  logic [7:0] y;
  assign y = T[1];
endinterface
module dut(output logic [7:0] y);
  ifc i();
  assign y = i.y;
endmodule
