import Image from "next/image";

// Az EduUp márkajel (diplomasapka + nyíl) és a felirat. A felirat szöveg, így a sötét felületen is olvasható.
export function BrandLogo() {
  return (
    <>
      <Image src="/eduup-mark.png" alt="" width={56} height={37} className="brand-logo" priority />
      <span className="brand-word" aria-hidden="true">
        <span>Edu</span><span className="brand-word-up">Up</span>
      </span>
    </>
  );
}
