// pass 564 grid A a05_lparam (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(input logic signed [3:0] s, output logic [7:0] z);
  localparam type ST = type(s);
  ST sv;
  assign sv = s;
  assign z = 8'(sv);
endmodule
