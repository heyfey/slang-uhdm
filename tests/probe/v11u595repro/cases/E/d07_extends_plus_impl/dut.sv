interface class Ka;
endclass
interface class Kb;
endclass
interface class Kc extends Kb, Ka;
endclass
class Impl implements Kc;
endclass
module top;
endmodule
