import { OralQuizRunner } from "@/components/oral-quiz-runner";

export default async function OralQuizPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  return <OralQuizRunner slug={slug} />;
}
