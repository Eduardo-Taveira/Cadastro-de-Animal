import { redirect } from "next/navigation";

// Esta versão só tem o Admin: a raiz leva direto para ele.
export default function Home() {
  redirect("/Admin");
}
