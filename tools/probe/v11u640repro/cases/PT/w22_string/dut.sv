interface itf #(parameter string A = "ab") (); logic a; modport m (input a); endinterface
module leaf #(parameter string A = {"c", "d"}) (itf.m p); endmodule
module dut (); itf #("xy") arr[2] (); leaf u (.p(arr[0])); endmodule
