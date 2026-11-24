interface bi; logic v; task automatic go(); endtask modport m(import go); endinterface
module a(bi.m p); initial p.go(); endmodule
module top; endmodule
