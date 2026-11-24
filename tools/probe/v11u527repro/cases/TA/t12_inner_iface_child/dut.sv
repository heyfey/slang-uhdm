interface bi; logic v; endinterface
module k(bi q); endmodule
module a(bi p); bi loc(); k u(.q(loc)); endmodule
module top; endmodule
