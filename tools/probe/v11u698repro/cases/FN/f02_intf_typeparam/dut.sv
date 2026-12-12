interface bus #(type T = int); T d; endinterface
module top; bus #(.T(byte)) b(); endmodule
