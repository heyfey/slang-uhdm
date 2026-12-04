// a $unit:: variable bit select
logic [5:0] uv;
module dut(output logic z);
  assign z = $unit::uv[2];
endmodule
