interface class Root;
endclass
interface class Left extends Root;
endclass
interface class Right extends Root;
endclass
class Impl implements Left, Right;
endclass
module top;
endmodule
