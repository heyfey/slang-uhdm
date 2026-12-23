// a $unit:: parameter in an inside range list
parameter int K = 5;
module dut(input int a, output logic z);
  assign z = a inside {[0:$unit::K], 9};
endmodule
